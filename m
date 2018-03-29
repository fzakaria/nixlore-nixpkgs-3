From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: Strip bonus libraries
Date: Thu, 29 Mar 2018 05:06:23 +0000
Message-ID: <37056.c377122901@nixpkgs.nixlore.dev>
In-Reply-To: <37056@nixpkgs.nixlore.dev>
References: <37056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37056#issuecomment-377122901
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, I haven't found a comprehensive list of what these "bonus" libraries are. So I decided to make my own:

| Bundled Library (no need for -lLIBNAME)    | Glibc | libSystem | musl  | MSVCRT | BSD libc | Bionic | Newlib |
|------------|-------|-----------|-------|--------|----------|--------|--------|
| libm       | \[ \] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libiconv   | \[X\] | \[ \]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libintl    | \[X\] | \[ \]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libpthread | \[X\] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libinfo    | \[ \] | \[X\]     | \[ \] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libcurses  | \[ \] | \[ \]     | \[ \] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libresolv  | \[ \] | \[ \]     | \[ \] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| librt      | \[X\] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libcrypt   | \[ \] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libxnet    | \[X\] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libdl      | \[ \] | \[ \]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libutil    | \[ \] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |

The program used to generate is:
```c
#include <sys/types.h>
#include <stdint.h>
#include <time.h>
#include <iconv.h>

#define bool int

double acos (double); // m
iconv_t iconv_open(const char *, const char *); // iconv
char *gettext (const char *); // intl
pthread_t pthread_self(void); // pthread
void si_search_module_set_flags(const char *, uint32_t); // info
bool has_colors(void); // curses
void res_close (void); // resolv
int clock_getres(clockid_t, struct timespec *); // rt
char *crypt (const char *, const char *); // crypt
int gethostname(char *, size_t len); // xnet
int dlinfo(void *, int, void *); // dl
int login_tty(int); // util

int main() {
  (void)acos(15);
  iconv_open("", "");
  gettext("HI");
  pthread_self();
  si_search_module_set_flags("", 0);
  has_colors();
  res_close();
  clock_getres(CLOCK_MONOTONIC, NULL);
  crypt("", "");
  gethostname((char *) "", 0);
  dlinfo(NULL, 0, NULL);
  login_tty(0);
}
```
If anyone has musl, MSVCRT, BSD libc, Bionic, or Newlib setup, please try compiling the above program (with no library flags) and report the results to me!
```
nix-shell -p stdenv.cc --run 'cc test.c'
```
Also report which are missing when you run this in a Nix stdenv:
```
nix-shell -p stdenv.cc --run 'cc -lm -liconv -lintl -lpthread -linfo -lcurses -lresolv -lrt -lcrypt -lxnet -ldl -lutil'
```
| Available Library (succeeds with -lLIBNAME)   | Glibc | libSystem | musl  | MSVCRT | BSD libc | Bionic | Newlib |
|------------|-------|-----------|-------|--------|----------|--------|--------|
| libm       | \[X\] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libiconv   | \[ \] | \[X\]     | \[ \] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libintl    | \[ \] | \[ \]     | \[ \] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libpthread | \[X\] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libinfo    | \[X\] | \[X\]     | \[ \] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libcurses  | \[X\] | \[ \]     | \[ \] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libresolv  | \[X\] | \[X\]     | \[ \] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| librt      | \[X\] | \[ \]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libcrypt   | \[X\] | \[ \]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libxnet    | \[X\] | \[ \]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libdl      | \[X\] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
| libutil    | \[X\] | \[X\]     | \[X\] | \[?\]  | \[?\]    | \[?\]  | \[?\]  |
