From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Wayland session uses llvmpipe for OpenGL, not hardware acceleration
Date: Sat, 28 Oct 2017 21:39:52 +0000
Message-ID: <30649.c340221579@nixpkgs.nixlore.dev>
In-Reply-To: <30649@nixpkgs.nixlore.dev>
References: <30649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30649#issuecomment-340221579
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KWin is using OpenGL with the proper hardware rendering.

#30828 does indeed fix it; XWayland's glxinfo now reports the proper render info:

```
...
Extended renderer info (GLX_MESA_query_renderer):                                                                            
    Vendor: X.Org (0x1002)                                                                                                   
    Device: Radeon RX 580 Series (AMD POLARIS10 / DRM 3.18.0 / 4.13.9, LLVM 5.0.0) (0x67df)                                  
    Version: 17.2.2                                                                                                          
    Accelerated: yes                                                                                                         
    Video memory: 8050MB
...
```

Thank you very much!
