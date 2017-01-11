From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.8.7 -> 1.9.1
Date: Wed, 11 Jan 2017 07:15:30 +0000
Message-ID: <21173.c271795878@nixpkgs.nixlore.dev>
In-Reply-To: <21173@nixpkgs.nixlore.dev>
References: <21173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21173#issuecomment-271795878
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade broke installation of plugins with native code (i.e. `vagrant-libvirt`). Here is the nix-shell snippet that previously worked:

    with import <nixpkgs> {}; {
      vagrantEnv = stdenv.mkDerivation {
        name = "vagrant-with-libvirt-deps";
        buildInputs = [ libvirt libxml2 libxslt pkgconfig vagrant ];
        LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath [ libvirt libxml2 libxslt ];
        shellHook = ''
          for vagrantPluginToInstall in vagrant-libvirt vagrant-vbguest; do
            if ! vagrant plugin list | grep -q $vagrantPluginToInstall ; then
              vagrant plugin install $vagrantPluginToInstall
            fi
          done
        '';
      };
    }

Now only `vagrant-vbguest` installation succeeds, but `vagrant-libvirt` fails with the following message:

    /nix/store/jwbhpwinw3wriic9hg8i0yza9cah8sw0-ruby-2.2.3-p0/lib/ruby/2.2.0/fileutils.rb:252:in `mkdir': Read-only file system @ dir_s_mkdir - /nix/store/qikalsydlmv1vbr38bd288p50wkm797b-vagrant-1.9.1/opt/vagrant/embedded/gems/extensions/x86_64-linux/2.2.0/ruby-libvirt-0.7.0 (Errno::EROFS)
