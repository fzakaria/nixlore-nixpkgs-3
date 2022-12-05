From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Mon, 05 Dec 2022 20:32:55 +0000
Message-ID: <61974.c1338130015@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#issuecomment-1338130015
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like [CycloneDX](https://cyclonedx.org/) would be the ideal fit. It is an easy to read JSON and can be BOTH a SBOM and a VEX (and many more things) at the same time. We could either expose the SBOM as a passthru argument/derivation or include it in the output of the derivation. You can then use a tool like [bombon](https://github.com/nikstur/bombon) (which I have written) to collect the SBOMs of the dependencies and assemble them into a single document for an arbitrary closure.
