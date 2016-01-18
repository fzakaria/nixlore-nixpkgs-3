From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add volume and cd events to acpid configuration
Date: Mon, 18 Jan 2016 19:48:04 +0000
Message-ID: <12441.c172633209@nixpkgs.nixlore.dev>
In-Reply-To: <12441@nixpkgs.nixlore.dev>
References: <12441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12441#issuecomment-172633209
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't think we should be duplicating every acpid option in the NixOS module system. It would be better to have a single generic option like:

```
services.acpid.events.volume-up = "...shell code...";
```
