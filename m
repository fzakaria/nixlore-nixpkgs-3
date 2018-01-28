From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fixupPhase breaks packages for which $out isn't a directory
Date: Sun, 28 Jan 2018 22:05:01 +0000
Message-ID: <34366.c361100373@nixpkgs.nixlore.dev>
In-Reply-To: <34366@nixpkgs.nixlore.dev>
References: <34366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34366#issuecomment-361100373
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I believe in my case the culprit is
```bash
         [[ "${!propagatedInputsSlice}" ]] || continue                                                                                                                                                             
                                                                                                                                                                                                                   
         mkdir -p "${!outputDev}/nix-support"             
```
