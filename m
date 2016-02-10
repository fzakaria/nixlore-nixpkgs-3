From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Wed, 10 Feb 2016 18:56:51 +0000
Message-ID: <12203.c182530001@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-182530001
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: (why) do we need to generate *.drv during hydra's eval? I would think it enough that you know the sources and attr-path, so instantiation could be postponed when each _individual_ job is processed in the queue. IIRC you said there is a first pass through the queue including a check that we don't have the outputs already, so that would seem a proper place to instantiate.
