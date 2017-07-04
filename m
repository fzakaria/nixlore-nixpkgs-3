From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Tue, 04 Jul 2017 07:41:38 +0000
Message-ID: <27105.c312804639@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-312804639
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Help me understand: it seems to me the current implementation ensures that the canonical localhost mapping comes first and so always will resolve correctly (unless you override the low-level `environment.etc."hosts".text` attr, but that defeats this PR as well).  The issue described in the linked discussion refers to situations where 127.0.0.1 resolves to something other than localhost (due to an earlier entry) but it's unclear how you can make that happen by adding stuff to `extraHosts` currently.

Can you elaborate?
