From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: sha256 depends on name
Date: Tue, 21 Apr 2020 19:27:18 +0000
Message-ID: <85703.c617366225@nixpkgs.nixlore.dev>
In-Reply-To: <85703@nixpkgs.nixlore.dev>
References: <85703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85703#issuecomment-617366225
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple If I remember correctly, the name of the tarball in the store does not matter because you use outputHashMode = "flat". The dependency is there because the tarball contains a directory called $name.
