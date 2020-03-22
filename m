From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: 2.48 -> 2.55 (and add options)
Date: Sun, 22 Mar 2020 10:40:17 +0000
Message-ID: <83114.c602178572@nixpkgs.nixlore.dev>
In-Reply-To: <83114@nixpkgs.nixlore.dev>
References: <83114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83114#issuecomment-602178572
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Adding an install phase takes care of your problem with the python path:                  ~
```                                                                                  
  installPhase = ''
    make install   
    mkdir -p $out/${pythonPackages.python.sitePackages}
    cp $out/share/gwyddion/pygwy/* $out/${pythonPackages.python.sitePackages}
  '';                                                                        
```  

But I can't get the python module to work, I keep getting an error: "could not import gtk". I don't understand where the python files are installed, do you?
