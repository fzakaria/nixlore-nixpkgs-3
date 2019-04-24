From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl/fetchzip fails based on file extension?
Date: Wed, 24 Apr 2019 14:35:40 +0000
Message-ID: <60157.c486268819@nixpkgs.nixlore.dev>
In-Reply-To: <60157@nixpkgs.nixlore.dev>
References: <60157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60157#issuecomment-486268819
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main culprit seems to be https://github.com/NixOS/nixpkgs/blob/f81ddbf8e7889e63496d3263f4ce28e5f9c79269/pkgs/tools/archivers/unzip/setup-hook.sh#L3
which is called by https://github.com/NixOS/nixpkgs/blob/28a95c4f7f1c46399e8938d7f3e08169cda61191/pkgs/stdenv/generic/setup.sh#L845

If we want to keep this behaviour maybe fetchurl should get some additional phases?
