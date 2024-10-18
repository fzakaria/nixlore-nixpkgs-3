From: "harryaskham" <harryaskham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: mention symlinkJoin in multiple-outputs section
Date: Fri, 18 Oct 2024 08:58:44 +0000
Message-ID: <36886.c2421883128@nixpkgs.nixlore.dev>
In-Reply-To: <36886@nixpkgs.nixlore.dev>
References: <36886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36886#issuecomment-2421883128
X-GitHub-Login: harryaskham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone finds this issue before they find the paragraph mentioned here, this worked for me for combining multiple small scripts into a utility package. For example a `pkgs/my-scripts.nix`

```nix
{pkgs, ...}: 

pkgs.symlinkJoin {                                                                                                                                                                                                                                                                                                                                                                                                           
  name = "my-scripts";                                                                                                                                                                                                                                                                                                                                                                                                
  paths = [
    (pkgs.writeShellScriptBin "script1" '' ... '');
    (pkgs.writers.writePython3Bin "script2" {} '' ... '');
    ...
  ];                                                                                                                                                                                                                                              
}
```

Which installs to make script1, script2 available on the PATH. An example like that would've helped me, will open a PR
