From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Wed, 08 Nov 2017 12:34:50 +0000
Message-ID: <31392.c342804674@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-342804674
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better to add `autoreconfHook` to help resolve #31236:

```
{ stdenv, fetchurl, autoreconfHook, texinfo }:

stdenv.mkDerivation rec {
  name = "time-${version}";
  version = "1.8";

  src = fetchurl {
    url = "mirror://gnu/time/${name}.tar.gz";
    sha256 = "06rfg8dn0q2r8pdq8i6brrs6rqrsgvkwbbl4kfx3a6lnal0m8bwa";
  };

  nativeBuildInputs = [ autoreconfHook texinfo ];

  meta = with stdenv.lib; {
    description = "Tool that runs programs and summarizes the system resources they use";

    longDescription = ''
      The `time' command runs another program, then displays
      information about the resources used by that program, collected
      by the system while the program was running.  You can select
      which information is reported and the format in which it is
      shown, or have `time' save the information in a file instead of
      displaying it on the screen.
      The resources that `time' can report on fall into the general
      categories of time, memory, and I/O and IPC calls.  Some systems
      do not provide much information about program resource use;
      `time' reports unavailable information as zero values.
    '';

    license = licenses.gpl3Plus;
    homepage = http://www.gnu.org/software/time/;
    platforms = platforms.unix;
  };
}
```
