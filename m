From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preview: add Shenandoah GC to openjdk packages by default
Date: Sat, 24 Mar 2018 05:39:50 +0000
Message-ID: <37722.c375848821@nixpkgs.nixlore.dev>
In-Reply-To: <37722@nixpkgs.nixlore.dev>
References: <37722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37722#issuecomment-375848821
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I'd think this is more likely to be useful for server workloads where consistent pause times at high heap sizes and large loads are a bigger priority than throughput; most desktop apps I'd *hope* aren't taking obscene amounts of RAM where proportional GC time starts being a major issue -- does LibreOffice really suffer from such bad pause times with large heaps? It really depends on how they set up their JRE to run...

Then again, desktop applications are *precisely* the place you want consistent latency, so maybe it's worth trying! But I haven't done that, I'm testing `.jar` file applications that can be monitored remotely through uses of tools like (the newly added) `jhiccup`.

That said, I can't give my own conclusive benchmarks yet, but in my limited testing, the basic results seem to align with what're on the [Shenandoah wiki](https://wiki.openjdk.java.net/display/shenandoah/Main) -- greatly lowered and far more consistent pause times with GC-heavy workloads at medium-ish heap sizes (in my case, about 16GB-20GB live).

![image](https://user-images.githubusercontent.com/3416/37860835-a8831064-2efb-11e8-96f5-598f8d39dab9.png)
