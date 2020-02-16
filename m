From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome window manager can't load GTK+3 introspection
Date: Sun, 16 Feb 2020 02:09:45 +0000
Message-ID: <75410.c586660714@nixpkgs.nixlore.dev>
In-Reply-To: <75410@nixpkgs.nixlore.dev>
References: <75410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75410#issuecomment-586660714
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like an issue with the `--version` command and not with the package in NixOS, from a quick glance it doesn't look like the flag uses the `--search` paths? The wrapped package has `exec "/nix/store/prkk8z2mclcl527m73ws4g9nc0m9ri0x-awesome-4.3/bin/.awesome-wrapped"  --search /nix/store/ywlwjyd40zviyyjj66azci1wdsxf56v9-luajit-2.1.0-beta3-lgi-0.9.2-1/lib/lua/5.1 --search /nix/store/ywlwjyd40zviyyjj66azci1wdsxf56v9-luajit-2.1.0-beta3-lgi-0.9.2-1/share/lua/5.1 "$@"` as the wrapping, and going into the last directory and running `awesome --version` there gives me the correct output. Have you enabled GTK3 support for Awesome? I have in my configuration and can't see the same error, I just see a bunch of warnings for colors etc. @psychon @Elv13 (sorry to bring you in), is this something that is from the Nix end or AwesomeWM end?
