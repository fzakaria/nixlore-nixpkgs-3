From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5, plasma-5: Make 'bin' output the first one
Date: Wed, 27 Sep 2017 12:44:45 +0000
Message-ID: <29827.c332508633@nixpkgs.nixlore.dev>
In-Reply-To: <29827@nixpkgs.nixlore.dev>
References: <29827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29827#issuecomment-332508633
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, those are pre-existing failures, given that before my commits nix wants to download everything from the binary cache except:
````
  /nix/store/1g8vq677zk1kgfl1yqahvvllgjz4v830-shotcut-17.02.drv
  /nix/store/m677056700iv7w4bsmkbrwdjlqvmn52p-python2.7-pyramid_mako-0.3.1.drv
  /nix/store/knm8k7r11iapl8aa5bcmac9jxc60wy06-uhd-3.10.2.0.drv
  /nix/store/3bg25d447l5dqm4anra667ypxhh8bmyp-gnuradio-3.7.11.drv
  /nix/store/95rdx1jl00zagf965gnssrrvi9ydd992-inspectrum-unstable-2017-05-31.drv
  /nix/store/y69lnhhhr3p92613blikk5cbakvi204q-vstsdk366_27_06_2016_build_61.zip.drv
  /nix/store/bzwb2bk7n1m8p0hg52hvagi3s8bwaxmc-vstsdk366_27_06_2016_build_61.drv
  /nix/store/csq0p5kziav4iwlzbx6n3fz3rxgrsywy-gnuradio-osmosdr-0.1.4.drv
  /nix/store/cdys7qa4wpmgklfyqz7ahi2zl7c56my4-gqrx-2.7.drv
  /nix/store/dm6yzxd6c7dkhnkf46wwhzv18vnyqv7a-digikam-5.4.0.drv
  /nix/store/dqgaad1lphfq39ky4vrq7ch33yx3lkmv-flightgear-2016.4.4.drv
  /nix/store/dql13p5bg7krqmxvb60pcmb8dg9g5sg6-casperjs-1.1.1.drv
  /nix/store/dr3wl9zsavl78k5fa792ixmrysy80js0-airwave-1.3.3.drv
  /nix/store/jb62dbpdzg33ri2b2kw4lwvqfprgvbn5-synfig-1.0.2.drv
  /nix/store/grwikpqx8mr27z220ayhcnmbghscvhiv-synfigstudio-1.0.2.drv
  /nix/store/hcns6pj2mcnz9ccs9bbwja02jng0m678-startkde.sh.drv
  /nix/store/jm9alss9d8g9y9c1z0waysvvf22z0jj3-snowman-2017-07-22.drv
  /nix/store/sd4qida8lyvdij8infrpw2gk3ivnwsih-subsurface-4.6.0.drv
  /nix/store/xpb238mr29nmym0al9d2cbgx5a87s36x-musescore-2.1.0.drv
````
