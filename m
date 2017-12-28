From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: universal-ctags can't create tempfile
Date: Thu, 28 Dec 2017 05:35:15 +0000
Message-ID: <33124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33124
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I want to use (universal-)ctags in my shell but it can't create its required temporary files.

### Steps to reproduce
Run on any C header (or any file I suppose):
```
$ ctags -x --c-kinds=fp my_C_headerl.h                                                                                                                                                                                                                   
ctags: cannot open temporary file : No such file or directory
```
if you do the same in a nix-shell it works because TMPDIR is defined.

The strace of a failure gives:
```
11056 open("/nix/store/mp62sgmr741sjglbpxi3yf3yav380hvr-universal-ctags-2017-09-22/etc/ctags/preload", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
11056 lstat("ctags", 0x7ffd85f54e00)    = -1 ENOENT (No such file or directory)
11056 getpid()                          = 11056
11056 openat(AT_FDCWD, "/build/tags.aYZmOm", O_RDWR|O_CREAT|O_EXCL, 0600) = -1 ENOENT (No such file or directory)
11056 write(2, "ctags: ", 7)            = 7
11056 write(2, "cannot open temporary file", 26) = 26
11056 write(2, " : No such file or directory", 28) = 28
11056 write(2, "\n", 1)                 = 1
11056 exit_group(1)                     = ?
11056 +++ exited with 1 +++
```
The universal ctags code involved in the error is
```
extern MIO *tempFile (const char *const mode, char **const pName)
{
	char *name;
	FILE *fp;
	MIO *mio;
	int fd;
#if defined(HAVE_MKSTEMP)
	const char *const pattern = "tags.XXXXXX";
	const char *tmpdir = NULL;
	fileStatus *file = eStat (ExecutableProgram);
# ifdef WIN32
	tmpdir = getenv ("TMP");
# else
	if (! file->isSetuid)
		tmpdir = getenv ("TMPDIR");
# endif
	if (tmpdir == NULL)
		tmpdir = TMPDIR;
	name = xMalloc (strlen (tmpdir) + 1 + strlen (pattern) + 1, char);
	sprintf (name, "%s%c%s", tmpdir, OUTPUT_PATH_SEPARATOR, pattern);
	fd = mkstemp (name);
	eStatFree (file);
#elif defined(HAVE_TEMPNAM)
	const char *tmpdir = NULL;
# ifdef WIN32
	tmpdir = getenv ("TMP");
# endif
	if (tmpdir == NULL)
		tmpdir = TMPDIR;
	name = tempnam (tmpdir, "tags");
	if (name == NULL)
		error (FATAL | PERROR, "cannot allocate temporary file name");
	fd = open (name, O_RDWR | O_CREAT | O_EXCL, S_IRUSR | S_IWUSR);
#else
	name = xMalloc (L_tmpnam, char);
	if (tmpnam (name) != name)
		error (FATAL | PERROR, "cannot assign temporary file name");
	fd = open (name, O_RDWR | O_CREAT | O_EXCL, S_IRUSR | S_IWUSR);
#endif
	if (fd == -1)
		error (FATAL | PERROR, "cannot open temporary file");
	fp = fdopen (fd, mode);
	if (fp == NULL)
		error (FATAL | PERROR, "cannot open temporary file");
	mio = mio_new_fp (fp, fclose);
	DebugStatement (
		debugPrintf (DEBUG_STATUS, "opened temporary file %s\n", name); )
	Assert (*pName == NULL);
	*pName = name;
	return mio;
}
```

the nix derivation contains,
```
  autoreconfPhase = ''
    ./autogen.sh --tmpdir
  '';

```
@mimadrid  Any reason not to set --tmpdir=/tmp ?


## Technical details

I am on nixos-unstable with sandbox on.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33124
