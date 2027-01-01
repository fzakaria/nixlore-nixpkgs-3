From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.nkdfu
Date: Fri, 01 Jan 2027 16:26:50 +0000
Message-ID: <608762.c8285541378@nixpkgs.nixlore.dev>
In-Reply-To: <608762@nixpkgs.nixlore.dev>
References: <608762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608762#issuecomment-8285541378
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again,
after updating my nix flake I've got the following build error:
```
error: Cannot build '/nix/store/2rqjd2c6bpsdy3d6b745sclwg4x9f73a-nitrokey-app2-2.5.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/54sjbzcr7ab6w0x6x1njhrq0b9ms7n2a-nitrokey-app2-2.5.2-dist
         /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2
       Last 25 log lines:
       > shrinking RPATHs of ELF executables and libraries in /nix/store/54sjbzcr7ab6w0x6x1njhrq0b9ms7n2a-nitrokey-app2-2.5.2-dist
       > checking for references to /build/ in /nix/store/54sjbzcr7ab6w0x6x1njhrq0b9ms7n2a-nitrokey-app2-2.5.2-dist...
       > patching script interpreter paths in /nix/store/54sjbzcr7ab6w0x6x1njhrq0b9ms7n2a-nitrokey-app2-2.5.2-dist
       > wrapping Qt applications in /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2/bin /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2/sbin /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2/libexec /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2/Applications
       > shrinking RPATHs of ELF executables and libraries in /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2
       > checking for references to /build/ in /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2...
       > patching script interpreter paths in /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2
       > stripping (with command strip and flags -S -p) in /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2/lib /nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2/bin
       > Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
       > wrapping `/nix/store/dcp0nxlpf2dl1fjw1p2zi0wwn7g8g9wv-nitrokey-app2-2.5.2/bin/nitrokeyapp'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: nitrokeyapp
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > No package metadata was found for nitrokey-app2
       > This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
       > Use the normalized name for the derivation's pname and its attribute name in python3Packages.
       > See https://packaging.python.org/en/latest/specifications/name-normalization/.
       For full logs, run:
         nix log /nix/store/2rqjd2c6bpsdy3d6b745sclwg4x9f73a-nitrokey-app2-2.5.2.drv
error: Cannot build '/nix/store/a2hyva5z5fziawv6v8hmgidwpsyqhb95-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2bw4dmkfwqvn4zwi7a7sydbdnxl3km79-home-manager-path
error: Cannot build '/nix/store/7qsisvz7drzmzqlbshia1nfc9qgq0j3j-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5s8gn64fni26vcca62hpn2cwmd8hz4ph-home-manager-generation
error: Cannot build '/nix/store/pkpqlbdyi2sv3fwhvk58fhyqvxz3s632-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2qna8v71gc7fl6lj5g94b3pilgpq509v-user-environment
error: Cannot build '/nix/store/1las3lxidjnmw8i9j4z68hn0gviisqr8-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ny2c1wn7xx5j7a3h279mzaa9chlf0nv7-etc
error: Cannot build '/nix/store/15b1jwckcp85mz5mmbj8iv6m5dp1a4qn-nixos-system-l14m-gamingpc-27.05.20261229.0a961f2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0ahw2filbn76dhbfg5gl17yylfbw9irh-nixos-system-l14m-gamingpc-27.05.20261229.0a961f2
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."l14m-gamingpc".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
