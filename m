From: "ag91" <ag91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Isabelle2016: sledgehammer exit code 127.
Date: Thu, 11 Aug 2016 08:44:26 +0000
Message-ID: <17659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17659
X-GitHub-Login: ag91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not all the executables of the /contrib directory are patched,
so some functionalities of the theorem prover fail. For instance, running the Sledgehammer tool (subwindow in the bottom bar of Isabelle starting window) always fail with:

```
"z3": A prover error occurred:
Abnormal termination with exit code 127. 
"cvc4": A prover error occurred:
Abnormal termination with exit code 127. 
"spass": A prover error occurred. (Pass the "verbose" option for details.) 
"e": A prover error occurred. (Pass the "verbose" option for details.) 
"remote_vampire": Error: SystemOnTPTP is not available.
```

The directory:

```
  /nix/store/i76cdmnxs4ra57zry1ppsw48jmr0f7a0-isabelle-2016/Isabelle2016/contrib:
  total used in directory 4 available 24659616
  dr-xr-xr-x 1 root root 388 Jan  1  1970 .
  dr-xr-xr-x 1 root root 276 Jan  1  1970 ..
  dr-xr-xr-x 1 root root 110 Jan  1  1970 csdp-6.x
  dr-xr-xr-x 1 root root  74 Jan  1  1970 cvc4-1.5pre-3
* dr-xr-xr-x 1 root root  60 Jan  1  1970 e-1.8
* dr-xr-xr-x 1 root root  86 Jan  1  1970 exec_process-1.0.3
  dr-xr-xr-x 1 root root  84 Jan  1  1970 Haskabelle-2015
  dr-xr-xr-x 1 root root  90 Jan  1  1970 isabelle_fonts-20160102
  dr-xr-xr-x 1 root root  60 Jan  1  1970 jdk
  dr-xr-xr-x 1 root root 198 Jan  1  1970 jfreechart-1.0.14-1
  dr-xr-xr-x 1 root root 118 Jan  1  1970 jortho-1.0-2
  dr-xr-xr-x 1 root root 122 Jan  1  1970 kodkodi-1.5.2
  dr-xr-xr-x 1 root root  84 Jan  1  1970 polyml-5.6-1
  -r--r--r-- 1 root root 164 Jan  1  1970 README
  dr-xr-xr-x 1 root root  30 Jan  1  1970 scala-2.11.7
* dr-xr-xr-x 1 root root  60 Jan  1  1970 spass-3.8ds
  dr-xr-xr-x 1 root root 186 Jan  1  1970 xz-java-1.2-1
* dr-xr-xr-x 1 root root  74 Jan  1  1970 z3-4.4.0pre
```

The sub directories marked with a star contain the x64 executables I tried to execute manually and I got: "Not such file or directory"
### Steps to reproduce

Run Isabelle and try to use Sledgehammer.
Then try to execute the executables in the marked directories, and you will obtain "Not such file or directory".
## Technical details
- System: 16.03.1171.9cb194c (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.1171.9cb194c"
## Possible solutions

I am definitely new to NixOS, but with my nonexistent experience I think at least two solutions are available:
1) I can substitute the broken software with the packaged one, as it is done with Java and Polyml in the Isabelle2016 derivation;

2) I can patch the executables with patchelf (hopefully).

I did not have time to try these so far, but I was wondering how difficult would be the 2nd: I think that using (1) can potentially break Isabelle since we would use different versions of the software in /contrib.
## Others

You guys are amazing! Thanks a lot for NixOS!!! 
It is the most elegant OS I ever tried!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17659
