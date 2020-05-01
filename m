From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: update generated runtime dependencies
Date: Fri, 01 May 2020 15:29:33 +0000
Message-ID: <86358.c622434567@nixpkgs.nixlore.dev>
In-Reply-To: <86358@nixpkgs.nixlore.dev>
References: <86358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86358#issuecomment-622434567
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a quick little script on all `.deb`s in my Nix store to find out which ones can't be built anymore:  

```bash
for deb in /nix/store/*.deb ; do nix show-derivation "$deb" | jq 'keys | .[0]' -r ; done | while read drv ; do nix-build --check "$drv" || echo "$drv" >> /tmp/broken ; done
```

```
"/nix/store/90fjshgnbdwf8zkirlsi0d40wslcwnza-libxcb-dri2-0.deb.drv"
"/nix/store/2qzhpphh8a18ql7klgp1cfbgnrga2xbk-libxcb-shape0.deb.drv"
"/nix/store/77alsjgckkhjh5rcrsc84dq57xjkampx-libxcb-xinerama0.deb.drv"
"/nix/store/5fwx5w634v7q9gf5h9qyvhci00yw5rnc-libpixman-1-0.deb.drv"
"/nix/store/61s9fqyvzidz6qn60psy9ddpdx4wgz5p-libldap-2.4-2.deb.drv"
"/nix/store/9zby5xjsh3qcjc6ygjbrk2qv65dzkwms-libhcrypto4-heimdal.deb.drv"
"/nix/store/0bfn9shya6q9x8izi19myzgih0ckiyqf-libgpg-error0.deb.drv"
"/nix/store/an2zg1s550vdahfvx5swj4fqdh4nq50g-libkrb5support0.deb.drv"
"/nix/store/4cbw1pzqz4k8wgqq3ahiajfh17rfr3n2-libxcb-xvmc0.deb.drv"
"/nix/store/5kjlg35c6xiwdsa9z1jz9bwj28rbkjgh-libcg.deb.drv"
"/nix/store/ddzb7knl08244km2h0nrm7w7kph4x8z3-libsdl2-mixer.deb.drv"
"/nix/store/10rc69xvrbmpd7jk0bkii43zllda31v7-libavahi-common3.deb.drv"
"/nix/store/09qd0v7dbp70wgy0lxy3kmvj5k0h7nqh-libasyncns0.deb.drv"
"/nix/store/8s16qbp3k19rjscsh7qgny4h9w28slsk-libasound2-plugins.deb.drv"
"/nix/store/61yh8l49qlih42wx2sq8d5bbx2widnp3-libspeexdsp1.deb.drv"
"/nix/store/f3rdxal48amisys413vfq5zf0yxzy2x9-libgnutls26.deb.drv"
"/nix/store/gngq8xjblivrxrwcyxfibfknxkgbswxj-libcomerr2.deb.drv"
"/nix/store/1z55hf9zmh05cd273gzbcfd25i80nd23-libsqlite3-0.deb.drv"
"/nix/store/6mhfdxw5yqq2w44zfvm1h3xy4riwc7vz-dconf-gsettings-backend.deb.drv"
"/nix/store/4kj1qkf8i0iigqbp29mhpl0675h6mhvn-libvorbis0a.deb.drv"
"/nix/store/1llf5z7a4xml03ls5razhi01h7l1pwmj-libnettle6.deb.drv"
"/nix/store/4dyn20v5rywav47w4yask1jczc6ycf3g-libgudev-1.0-0.deb.drv"
"/nix/store/39yv2qkzgi0jlvyaqg6mjzs94k6zszh3-libxcb-dri3-0.deb.drv"
"/nix/store/7ykzrsrh1pl9rg4rqzg4glv170dngjsw-libmikmod2.deb.drv"
"/nix/store/g9zg1ixklyrxwrgb7qfaz7qkmh7l3085-libtasn1-3.deb.drv"
"/nix/store/5rfv9kmqiv8d2rsn5inz66jsiwq10yw4-libxcb-dri2-0.deb.drv"
```
