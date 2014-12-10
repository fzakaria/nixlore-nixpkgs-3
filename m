From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate resume no longer works
Date: Wed, 10 Dec 2014 10:31:40 +0000
Message-ID: <5219.c66432330@nixpkgs.nixlore.dev>
In-Reply-To: <5219@nixpkgs.nixlore.dev>
References: <5219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5219#issuecomment-66432330
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. By deleting the `resumeDevice` from config it gets generated from my swap setting, which is generated as `/dev/disk/by-uuid/foo` by default. I'll add a check into the expression to prevent it to silently accept the old-style format.
