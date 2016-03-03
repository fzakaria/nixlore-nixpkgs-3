From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make scala versions explicit
Date: Thu, 03 Mar 2016 17:21:01 +0000
Message-ID: <13622.c191869706@nixpkgs.nixlore.dev>
In-Reply-To: <13622@nixpkgs.nixlore.dev>
References: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622#issuecomment-191869706
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't use the same checkout of nixpkgs then by definition you're not testing the same thing everywhere. There are a lot of things changing here besides scala that your program might depend on.
The issue right now is that we have an easy mechanism to create per-project shell.nix files, but it doesn't tie to a specific nixpkgs checkout, it would be nice to have that for sure. Note that even if the user is on nixos-15.03 or something, you can still install software from another channel so that's fine.

That being said, I think we _should_ package more versions of Scala. There is just a tension not to include too much things if possible.

Usually for libraries we try to only retain the latest stable version or two depending on b/c breakage. For languages it seems like breakage might be more subtle and there is a desire to test the software against different versions. I don't know Scalas' ecosystem enough to determine how useful it is to test against minor version changes or not, that's why I was asking.
