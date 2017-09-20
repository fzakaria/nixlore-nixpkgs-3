From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 20 Sep 2017 10:05:50 +0000
Message-ID: <29295.c330806931@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-330806931
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My strong opinion is that we can't do changes that will break users' installations "by default" (without them doing anything other than upgrading), no matter how far in the future. (Unless it can't be avoided, or we're talking about something really prominent and important for everyone, like `mutableUsers` you mentioned. Clearly we don't have this case here.) As a user I would really dislike to see such behaviour.

> if there was a way to differentiate between a config having the NixOS default AND explicitly setting the option to true/false in own config (...) But I don't think that's possible.

This **is** possible (unless I misunderstand you here): I can make the `manageGitoliteRc` option tri-state by using the type `types.nullOr types.bool`. By default it would be `null` (the user didn't make a choice), and it can be explicitly set to either `true` or `false`.

With this, we can have a broader array of behaviour **in case there are custom modifications**. For example, if `manageGitoliteRc` is explicitly set to `true` **or** `extraGitoliteRc` is specified, then error out of the initialization script; if `manageGitoliteRc` is not set, then just issue a warning and continue without overwriting user's customizations or breaking his installation.

In case of no custom modifications, the `.gitolite.rc` file would be replaced with a NixOS-managed symlink by default (that is, unless `manageGitoliteRc` is explicitly set to `false`).

An alternative variant would be to `let effectiveManageGitoliteRc = (cfg.manageGitoliteRc == true || cfg.extraGitoliteRc != "")` and use this value to decide whether we manage the file or not. This way, we can have an error if there is a conflict between declarative options and customizations in the file, without breaking existing installations by default. It's also simpler than the variant above. However, this way we will never have `.gitolite.rc` managed by default, and the users will not get any notification/warning about the new declarative options.
