From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Thu, 19 Mar 2020 13:22:00 +0000
Message-ID: <82929.rc395019609@nixpkgs.nixlore.dev>
In-Reply-To: <82929.rc394997109@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.rc394997109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r395019609
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -126,6 +126,44 @@ rec {
> [...]
>        mapAttrsToStringsSep "\n" mkSection attrsOfAttrs;
>  
> +  /* Generate a git-config file from an attrset.
> +   */
> +  toGitINI = attrs:
> +    with builtins;
> +    let
> +      # create [section "subsection"] keys from "section.subsection" attrset names

I wasn't sure if there would be other sections with that type of notation. At the moment the nixos module only configures gerrit.config. I had in mind that it could also be used to generate the other config files. For example I have this one:

`its/actions-its-jira.config`
```ini
# https://gerrit.googlesource.com/plugins/its-base/+/master/src/main/resources/Documentation/config-rulebase-common.md
[rule "open"]
    event-type = patchset-created
    action = add-standard-comment
[rule "merged"]
    event-type = change-merged
    action = add-standard-comment
[rule "abandoned"]
    event-type = change-abandoned
    action = add-standard-comment
[rule "restored"]
    event-type = change-restored
    action = add-standard-comment
```
