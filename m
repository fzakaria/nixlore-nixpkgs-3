From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Archive fetched by fetchFromGitHub is unpacked regardless of hash check
Date: Thu, 20 Jun 2019 13:13:53 +0000
Message-ID: <63564.c504020869@nixpkgs.nixlore.dev>
In-Reply-To: <63564@nixpkgs.nixlore.dev>
References: <63564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63564#issuecomment-504020869
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchFromGitHub` uses `fetchzip` when possible. Zip implementations typically don't produce archives deterministically, thus requiring us taking the hash over the contents of the archive.
