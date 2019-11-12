From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.tensorflow: 1.14.0 -> 1.15.0
Date: Tue, 12 Nov 2019 23:32:50 +0000
Message-ID: <71282.c553166496@nixpkgs.nixlore.dev>
In-Reply-To: <71282@nixpkgs.nixlore.dev>
References: <71282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71282#issuecomment-553166496
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau no problem!

Subsequent build failed on this 

~~~
      # for some reason some of the required libs are in the targets/x86_64-linux                                                                                                             
      # directory; not sure why but this works around it                                                                                                                                      
      "${cudatoolkit}/targets/${stdenv.system}"                                                                                                                                               
~~~

I'm building using cudatoolkit 10. Which is not the default in all-packages. I wonder if this workaround is specific to cudatoolkit 9?
