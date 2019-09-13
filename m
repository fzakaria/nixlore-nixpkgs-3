From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Fri, 13 Sep 2019 00:26:09 +0000
Message-ID: <68620.c531055348@nixpkgs.nixlore.dev>
In-Reply-To: <68620@nixpkgs.nixlore.dev>
References: <68620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-531055348
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `pname` is not set then it is not a project (in repology's sense and also with the meaning that `name` does not contain project name and/or version)

As fair as I know, we do not have formally defined semantics for `pname`.

> Would it be correct to extract `pname` and `version` from `name`s like "CVE-2017-6827+CVE-2017-6828+CVE-2017-6832+CVE-2017-6835+CVE-2017-6837.patch", "unit-user-.service", "ntfs-3g_ntfsprogs-2017.3.23.tgz" or "daemon.conf" ?

Those derivations would not be listed by `nix-env`. Which makes me wonder how does `nix-env` which attributes are packages and which are not.
