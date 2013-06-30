From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATI driver trouble
Date: Sun, 30 Jun 2013 07:36:17 +0000
Message-ID: <687.c20243548@nixpkgs.nixlore.dev>
In-Reply-To: <687@nixpkgs.nixlore.dev>
References: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687#issuecomment-20243548
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about these lines:

 (EE) AIGLX error: failed to load OpenGL driver
 (EE) AIGLX: reverting to software rendering

In my miner rig configuration with ATI cards i had to do this, because this
has still not yet been patched:

  # Fix dri and link fglrx_dri.so
  system.activationScripts.drifix = ''

```
  # Create the required /usr/lib/dri/fglrx_dri.so;
  mkdir -p /usr/lib/dri
  ln -fs /run/opengl-driver/lib/fglrx_dri.so /usr/lib/dri/fglrx_dri.so
'';
```

On Sat, Jun 29, 2013 at 3:33 PM, Matej Cotman notifications@github.comwrote:

> There are two graphics cards in the laptop and I switched off the second
> one long time ago, I am using integrated graphics on the CPU:
> http://www.notebookcheck.net/AMD-A-Series-A8-4500M-Notebook-Processor.74884.0.html
> Second graphics card is: AMD Radeon HD 7670M 1GB,GDDR5, which I would like
> to test and use but for now I think the priority is on the integrated one.
> Here is the X log: https://gist.github.com/anonymous/5891064
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/687#issuecomment-20229881
> .
