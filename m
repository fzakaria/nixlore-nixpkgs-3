From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonMetadataCheckHook: list installed module on failure
Date: Sun, 27 Dec 2026 20:44:37 +0000
Message-ID: <608179.c8130053039@nixpkgs.nixlore.dev>
In-Reply-To: <608179@nixpkgs.nixlore.dev>
References: <608179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608179#issuecomment-8130053039
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pypaInstallPhase` does:
```
for wheel in *.whl; do
    @pythonInterpreter@ -m installer --prefix "$out" --executable "@python@" "$wheel"
done
```

so there might be cases of multiple installed packages
