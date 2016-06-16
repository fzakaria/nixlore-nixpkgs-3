From: "endian0A" <endian0A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Metasploit Update -- 3.3.1 -> 4.12.5
Date: Thu, 16 Jun 2016 01:07:06 +0000
Message-ID: <16256.c226362931@nixpkgs.nixlore.dev>
In-Reply-To: <16256@nixpkgs.nixlore.dev>
References: <16256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16256#issuecomment-226362931
X-GitHub-Login: endian0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to leverage bundleEnv and bundix several times, but I am _guessing_ that this is because bundix does not support gem grouping.  Patching this is out of the stock Gemfile  for every version of msf does not seem like fun...

After researching this a little, it seems that bundix is not correctly generating my gemspec.nix file.  A local gem needs to be built from an included .gemspec file that is part of MSF.  Basically, bundix croaks with the following:

Gemfile.lock snippet:
```
PATH
  remote: .
  specs:
    metasploit-framework (4.12.5)
      actionpack (~> 4.2.6)
      activerecord (~> 4.2.6)
      activesupport (~> 4.2.6)
      bcrypt
      filesize
      jsobfu
      json
      metasm
      metasploit-concern
      metasploit-credential
      metasploit-model
      metasploit-payloads (= 1.1.11)
      metasploit_data_models
      msgpack
      network_interface
      nokogiri
      octokit
      openssl-ccm
      packetfu
      patch_finder
      pcaprub
      pg
      railties
      rb-readline-r7
      recog
      redcarpet
      robots
      rubyzip
      sqlite3
      tzinfo
      tzinfo-data
...
```
```
> bundix -d 

... 

Skipping metasploit-framework: unkown bundler source
/nix/store/95rivqawf6mppyaqk07pz094pplb5a5k-bundix-2.0.5/lib/ruby/gems/2.1.3/gems/bundix-2.0.5/lib/bundix/source.rb:11:in `convert'
/nix/store/95rivqawf6mppyaqk07pz094pplb5a5k-bundix-2.0.5/lib/ruby/gems/2.1.3/gems/bundix-2.0.5/lib/bundix.rb:47:in `convert_spec'
/nix/store/95rivqawf6mppyaqk07pz094pplb5a5k-bundix-2.0.5/lib/ruby/gems/2.1.3/gems/bundix-2.0.5/lib/bundix.rb:37:in `block in convert'
/nix/store/95rivqawf6mppyaqk07pz094pplb5a5k-bundix-2.0.5/lib/ruby/gems/2.1.3/gems/bundix-2.0.5/lib/bundix.rb:36:in `reverse_each'
/nix/store/95rivqawf6mppyaqk07pz094pplb5a5k-bundix-2.0.5/lib/ruby/gems/2.1.3/gems/bundix-2.0.5/lib/bundix.rb:36:in `with_object'
/nix/store/95rivqawf6mppyaqk07pz094pplb5a5k-bundix-2.0.5/lib/ruby/gems/2.1.3/gems/bundix-2.0.5/lib/bundix.rb:36:in `convert'
/nix/store/95rivqawf6mppyaqk07pz094pplb5a5k-bundix-2.0.5/lib/ruby/gems/2.1.3/gems/bundix-2.0.5/bin/bundix:36:in `<top (required)>'
/home/matt/.nix-profile/bin/bundix:14:in `load'
/home/matt/.nix-profile/bin/bundix:14:in `<main>'

```
And obviously only generates this for the msf gem:
```
  metasploit-framework = {
    dependencies = ["actionpack" "activerecord" "activesupport" "bcrypt" "filesize" "jsobfu" "json" "metasm" "metasploit-concern" "metasploit-credential" "metasploit-model" "metasploit-payloads" "metasploit_data_models" "msgpack" "network_interface" "nokogiri" "octokit" "openssl-ccm" "packetfu" "patch_finder" "pcaprub" "pg" "railties" "rb-readline-r7" "recog" "redcarpet" "robots" "rubyzip" "sqlite3" "tzinfo" "tzinfo-data"];
  };

```
