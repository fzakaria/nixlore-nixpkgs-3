From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sat, 17 Mar 2018 15:32:20 +0000
Message-ID: <36927.c373928922@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-373928922
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If using ```--json```, we must communicate to users that "--stats" cannot be used in "extraCreateArgs", because of the ```--json``` implementation detail. To get the same effect, one must do ```borg info $lastArchive``` in a postHook.

And using ```borg list --short --last 1``` is racy, so I think that's out the window.

I think I'm leaning towards something like "archiveBaseName" and "archiveDateFormat" module options. Although that removes the possibility to use borg variable substitution in archive names ("{hostname}-{user}-{now}"), I don't see it as a big loss. The same variable expansion can be done with Nix.

Thoughs?
