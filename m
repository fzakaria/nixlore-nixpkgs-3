From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tk-8.6.6: demos/hello: exec: wish8.6: not found
Date: Mon, 27 May 2019 18:42:07 +0000
Message-ID: <31311.c496283386@nixpkgs.nixlore.dev>
In-Reply-To: <31311@nixpkgs.nixlore.dev>
References: <31311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31311#issuecomment-496283386
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue. I'm able to reproduce in tk8.6.6. The problem is that the `hello` script does not have the path to wish8.6 hardcoded.

Contents of hello
```console
$ cat /nix/store/pyd7zbb9rjlphbrqdbk4lyagnma4ya8g-tk-8.6.9/lib/tk8.6/demos/hello
#!/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/sh
# the next line restarts using wish \
exec wish8.6 "$0" ${1+"$@"}

# hello --
# Simple Tk script to create a button that prints "Hello, world".
# Click on the button to terminate the program.

package require Tk

# The first line below creates the button, and the second line
# asks the packer to shrink-wrap the application's main window
# around the button.

button .hello -text "Hello, world" -command {
    puts stdout "Hello, world"; destroy .
}
pack .hello

# Local Variables:
# mode: tcl
# End:
```
