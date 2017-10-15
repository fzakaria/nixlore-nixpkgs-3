From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot.nix: fallback to interactive password entry when no keyfile found
Date: Sun, 15 Oct 2017 11:47:33 +0000
Message-ID: <30416.c336706131@nixpkgs.nixlore.dev>
In-Reply-To: <30416@nixpkgs.nixlore.dev>
References: <30416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30416#issuecomment-336706131
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timeout feels somewhat wrong to me (what if you have a long password?). Something better may be to set a number of retries before booting continues. Usual three seems to be enough. What do you think?

EDIT: I need to test that, but won't ^C kill the password prompt?
