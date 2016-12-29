From: "BostonEnginerd" <BostonEnginerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impressive (presentation software) Crash
Date: Thu, 29 Dec 2016 18:53:18 +0000
Message-ID: <21501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21501
X-GitHub-Login: BostonEnginerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I installed nixos.impressive using the command:

nix-env -iA nixos.impressive

The program crashes when I try to run it:

Impressive version: 0.10.5
Python version: 2.7.13 (default, Dec 17 2016, 20:05:07)
[GCC 5.4.0]
PyGame version: 1.9.1release
PIL version: 1.1.7
PyOpenGL version: 3.1.0
Operating system: Linux 4.4.39 (x86_64)
Command line: /nix/store/4np5kfiqp77hln8qn14p12vqpf0s76rv-impressive-0.10.5/bin/.impressive-wrapped work/2_Customers/AMAT/2016-06-23_MCV/semilab_intro.pdf
Traceback (most recent call last):
  File "/nix/store/4np5kfiqp77hln8qn14p12vqpf0s76rv-impressive-0.10.5/bin/.impressive-wrapped", line 4695, in <module>
    run_main()
  File "/nix/store/4np5kfiqp77hln8qn14p12vqpf0s76rv-impressive-0.10.5/bin/.impressive-wrapped", line 4145, in run_main
    main()
  File "/nix/store/4np5kfiqp77hln8qn14p12vqpf0s76rv-impressive-0.10.5/bin/.impressive-wrapped", line 3952, in main
    glTexImage2D(GL_TEXTURE_2D, 0, 1, 256, 64, 0, GL_LUMINANCE, GL_UNSIGNED_BYTE, LogoImage.tostring())
  File "/nix/store/i7iq53ziwv2l2brs23l9bvkaf6wgka9l-python2.7-Pillow-3.4.2/lib/python2.7/site-packages/PIL/Image.py", line 699, in tostring
    "Please call tobytes() instead.")
NotImplementedError: tostring() has been removed. Please call tobytes() instead.

### Steps to reproduce

1) Install impressive
2) call impressive on a PDF file.
3) Crash.

## Technical details

* System: 16.09.1368.435b5f8 (Flounder)
* Nix version: nix-env (Nix) 1.11.4

* Nixpkgs version: "16.09.1368.435b5f8"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21501
