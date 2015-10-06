From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: rework environment handling
Date: Tue, 06 Oct 2015 12:56:24 +0000
Message-ID: <10227.c145848291@nixpkgs.nixlore.dev>
In-Reply-To: <10227@nixpkgs.nixlore.dev>
References: <10227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10227#issuecomment-145848291
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO `environment.sessionVariables` should not be passed to systemd units because it makes their behaviour unpredictable - you don't know what variables are in there, and how they will affect the unit (it can cause a unit to become "infected" by variables set by another NixOS module).
