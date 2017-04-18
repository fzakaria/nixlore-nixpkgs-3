From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub module: efiInstallAsRemovable description wrap <para> in <note>
Date: Tue, 18 Apr 2017 17:55:41 +0000
Message-ID: <24987.c294928630@nixpkgs.nixlore.dev>
In-Reply-To: <24987@nixpkgs.nixlore.dev>
References: <24987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24987#issuecomment-294928630
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at it some more, I think the issue is with the website. Before the xml is parsed it gets wrapped in a ``  instead of a `<para>` so during parsing the `` gets ignored and it tries to close a non existent `<para>`.
