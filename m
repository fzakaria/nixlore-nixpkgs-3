From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: function to remove requirements.txt/setup.py constraints
Date: Tue, 18 Feb 2020 08:54:56 +0000
Message-ID: <21278.c587348683@nixpkgs.nixlore.dev>
In-Reply-To: <21278@nixpkgs.nixlore.dev>
References: <21278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21278#issuecomment-587348683
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading https://github.com/pypa/setuptools/issues/894 again. The `buildPhase` will produce a wheel, and that will contain the constraints (in METADATA, the Requires-Dist rows). We can thus fix it at our side by patching the wheel. Would also need to fix then the hash for METADATA in RECORD. The are tools to manipulate wheels. This can be implemented in a hook.
