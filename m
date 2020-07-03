From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp: bad interpreter
Date: Fri, 03 Jul 2020 19:01:34 +0000
Message-ID: <60937.c653652093@nixpkgs.nixlore.dev>
In-Reply-To: <60937@nixpkgs.nixlore.dev>
References: <60937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60937#issuecomment-653652093
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spent some time in `gdb` and it looks like the extension mapping from `pygimp.interp` file only searches `python2` in path, not in the mapping described on previous lines and registered in 

* `pygimp.interp`: https://gitlab.gnome.org/GNOME/gimp/-/blob/GIMP_2_10_20/plug-ins/pygimp/Makefile.am#L156-160
* `gimp_interpreter_db_add_program`: https://gitlab.gnome.org/GNOME/gimp/-/blob/df5b363a9606fb7897b6a288ba24a05517219f54/app/plug-in/gimpinterpreterdb.c#L315
* `gimp_interpreter_db_add_extension` https://gitlab.gnome.org/GNOME/gimp/-/blob/df5b363a9606fb7897b6a288ba24a05517219f54/app/plug-in/gimpinterpreterdb.c#L394-398

~~But it looks like the check is only a warning and has no bearing on later execution since at the [end of `gimp_interpreter_db_load`](https://gitlab.gnome.org/GNOME/gimp/-/blob/df5b363a9606fb7897b6a288ba24a05517219f54/app/plug-in/gimpinterpreterdb.c#L183), the programs not matched in `PATH` are resolved in the program mapping database.~~ The extension is [not actually inserted to the database](https://gitlab.gnome.org/GNOME/gimp/-/blob/df5b363a9606fb7897b6a288ba24a05517219f54/app/plug-in/gimpinterpreterdb.c#L404-411) so some other mechanism than extension matching must be involved – perhaps shebangs are applied.

We will still want to hardcode the path to ensure purity.
