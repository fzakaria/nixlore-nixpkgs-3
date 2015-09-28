From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Mon, 28 Sep 2015 07:52:02 +0000
Message-ID: <10100.c143663268@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-143663268
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: If docker changes its default backend (and NixOS does not have a default one), we'd have to rebuild all containers, apparently. Is that a big deal? (I don't think so.)

But if changing backend is a big deal, we (NixOS) should definitely not do that. Meaning, we use "devicemapper" or null as default for storageDriver. Or remove that option completely and let users pass --storage-driver=x in extraOptions. (I think the last option is what I'm leaning towards at the moment.)
