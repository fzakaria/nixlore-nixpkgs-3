From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.11.1 -> 0.13
Date: Thu, 09 Aug 2018 02:54:09 +0000
Message-ID: <44226.c411620166@nixpkgs.nixlore.dev>
In-Reply-To: <44226@nixpkgs.nixlore.dev>
References: <44226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44226#issuecomment-411620166
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could build it locally but it crashed on startup
```
[2018-08-09 11:44:09.865693] [0x00007ffb98896a00] [info]    cf: loading: "/home/teto/.config/astroid/config"
[2018-08-09 11:44:09.865723] [0x00007ffb98896a00] [warning] cf: making runtime dir..
[2018-08-09 11:44:09.866115] [0x00007ffb98896a00] [info]    cf: version: 11
[2018-08-09 11:44:09.866211] [0x00007ffb98896a00] [debug]   cf: check config..
[2018-08-09 11:44:09.866225] [0x00007ffb98896a00] [error]   cf: the config file is an old version (9), the current version is: 11
[2018-08-09 11:44:09.866229] [0x00007ffb98896a00] [warning] cf: missing values in config have been updated with defaults (old version: 9, new: 11)
[11:44:09] [0x00007ffb98896a00] [M] [info] welcome to astroid! - 0.13.0
[11:44:09] [0x00007ffb98896a00] [M] [info] date: init.
[11:44:09] [0x00007ffb98896a00] [M] [info] db path: /home/teto/Maildir
terminate called after throwing an instance of 'boost::exception_detail::clone_impl<boost::exception_detail::error_info_injector<boost::property_tree::ptree_bad_data> >'
  what():  conversion of data to type "b" failed
zsh: abort      result/bin/astroid

```
anyway, I am still reluctant in having vim as a default dependency. Can't astroid use the value of EDITOR instead ? in worst case, it won't launch the editor and print a warning. If you insist in having nix manage the configuration, I recommand to look at the new home-manager infrastructure for mails, some cool stuff is happening https://github.com/rycee/home-manager/pull/318
