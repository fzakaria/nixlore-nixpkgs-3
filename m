From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add crypto options
Date: Thu, 21 Jun 2018 00:39:57 +0000
Message-ID: <41798.c398940481@nixpkgs.nixlore.dev>
In-Reply-To: <41798@nixpkgs.nixlore.dev>
References: <41798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41798#issuecomment-398940481
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But what is your criteria for adding something

Honest question: what are ever the criteria? Is there a guideline? It seems like every module in the whole OS is subject to an arbitrary decision on how much of the configuration space to support "properly". Most modules of significant complexity seem not to support it all.

I've always seen deferring of module options to an `extraConfig` to be a necessary (due to manpower), but ultimately undesirable, practice, and thought that the more of the configuration space is supported, the better. Especially for something like `sshd`, where these things are quite stable; once the module code is in place, it should keep working and hopefully not need much maintenance.

What are the downsides? Worry about maintenance? Or does it bog down Hydra or something too?
