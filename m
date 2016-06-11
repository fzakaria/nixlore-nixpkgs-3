From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygit2: 0.23.1 -> 0.24.0
Date: Sat, 11 Jun 2016 16:36:50 +0000
Message-ID: <15986.c225373515@nixpkgs.nixlore.dev>
In-Reply-To: <15986@nixpkgs.nixlore.dev>
References: <15986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15986#issuecomment-225373515
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving up on this,

I managed to replicate the same travis build failure by using a vagrantfile that executes the same steps as .travis.yml. But I honestly don't understand the 'why' of those steps, or the root cause of that failure.

Thinking about what a typical CI process would be for a change like this, and looking to the travis setup I came up with a Vagrantfile which does build correctly.
```
\> cat Vagrantfile
vbox_version = `VBoxManage --version`

Vagrant.configure(2) do |config|
  config.vm.box = "ubuntu/trusty64"
  config.vm.network "private_network", ip: "192.168.33.96", nic_type: "virtio"

  config.vm.provider "virtualbox" do |vb|
     vb.memory = "3072"
     vb.customize ["modifyvm", :id, "--natdnshostresolver1", "on"]
     vb.customize ["modifyvm", :id, "--natdnsproxy1", "on"]
     vb.customize [ "guestproperty", "set", :id, "/VirtualBox/GuestAdd/VBoxService/--timesync-set-threshold", 10000 ]
     vb.customize ["modifyvm", :id, "--nictype1", "virtio"]
     vb.customize ["modifyvm", :id, "--paravirtprovider", "kvm"] if vbox_version.to_f >= 5.0
     vb.customize ["storagectl", :id, "--name", "SATAController", "--hostiocache", "on"]
     vb.customize ["modifyvm", :id, "--ioapic", "on"]
     vb.customize ["modifyvm", :id, "--cpus", `#{RbConfig::CONFIG['host_os'] =~ /darwin/ ? 'sysctl -n hw.ncpu' : 'nproc'}`.chomp]

     vb.linked_clone = true if Vagrant::VERSION =~ /^1.8/
  end
  config.vm.provision "shell", privileged: true, inline: <<-SHELL
    groupadd nixbld
    usermod -G nixbld vagrant
    apt-get update
    apt-get install -y build-essential git
    test -e /swapfile || ( dd if=/dev/zero of=/swapfile bs=1M count=2048 &&  mkswap /swapfile )
    swapon /swapfile || echo
  SHELL

  config.vm.provision "shell", privileged: false, inline: <<-SHELL
     git clone https://github.com/NixOS/nixpkgs.git
     cd nixpkgs
     git config --global user.email "me@example.com"
     git config --global user.name "Your Name"

     git remote add Azulinho https://github.com/Azulinho/nixpkgs.git
     set -e
     git fetch Azulinho
     git merge Azulinho/update_libgit2_to_v24

     curl https://nixos.org/nix/install | sh
    . /home/vagrant/.nix-profile/etc/profile.d/nix.sh
    nix-build nixos/release.nix -A options --show-trace
    nix-build pkgs/top-level/release.nix -A tarball --show-trace
  SHELL

  config.vm.provision "shell", privileged: true, inline: <<-SHELL
    cd /home/vagrant/nixpkgs
    . /home/vagrant/.nix-profile/etc/profile.d/nix.sh
    nix-build --option build-use-chroot true $PWD -A python27Packages.powerline -A gitfs -A python35Packages.pygit2 -A python27Packages.pygit2 -A python35Packages.powerline
  SHELL
end
```
my time is considerable more valuable than the size of this fix, so I will just cut my losses and give up on this.
