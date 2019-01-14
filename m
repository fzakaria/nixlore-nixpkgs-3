From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: leave thunderbolt rule alone, it's builtin
Date: Mon, 14 Jan 2019 00:28:25 +0000
Message-ID: <53905.c453879856@nixpkgs.nixlore.dev>
In-Reply-To: <53905@nixpkgs.nixlore.dev>
References: <53905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53905#issuecomment-453879856
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the [manual page](https://www.freedesktop.org/software/systemd/man/udev.html#RUN%7Btype%7D), it looks you are right:

> <dl>
> <dt id="RUN{type}">`RUN{*`type`*}`</dt>
> <dd>Add a program to the list of programs to be executed after
>             processing all the rules for a specific event, depending on
>             "`type`":<dl class="variablelist"><dt id="program">"`program`"</dt><dd>Execute an external program specified as the assigned
>                   value. If no absolute path is given, the program is expected
>                   to live in `/usr/lib/udev`; otherwise, the
>                   absolute path must be specified.This is the default if no *`type`*
>                   is specified.</dd><dt id="builtin">"`builtin`"</dt><dd>As `program`, but use one of the
>                   built-in programs rather than an external one.</dd></dl>The program name and following arguments are separated by spaces.
>             Single quotes can be used to specify arguments with spaces.This can only be used for very short-running foreground tasks. Running an
>             event process for a long period of time may block all further events for
>             this or a dependent device.Starting daemons or other long-running processes is not appropriate
>             for udev; the forked processes, detached or not, will be unconditionally
>             killed after the event handling has finished.Note that running programs that access the network or mount/unmount
>             filesystems is not allowed inside of udev rules, due to the default sandbox
>             that is enforced on `systemd-udevd.service`.</dd>
> </dl>
