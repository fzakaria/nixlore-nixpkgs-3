From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.2.0 -> 3.3.0
Date: Sat, 21 Oct 2017 23:56:57 +0000
Message-ID: <30646.c338440739@nixpkgs.nixlore.dev>
In-Reply-To: <30646@nixpkgs.nixlore.dev>
References: <30646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30646#issuecomment-338440739
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made another [attempt](https://github.com/NixOS/nixpkgs/compare/master...LumiGuide:opencv-3.3.0-protobuf-fix-2) at fixing the protobuf issue but failed. 

A quick way to reproduce the bug is to checkout that branch and run:

```
$ nix-build -A haskellPackages.opencv-extra
...
[libprotobuf ERROR google/protobuf/descriptor_database.cc:57] File already exists in database: caffe.proto
[libprotobuf FATAL google/protobuf/descriptor.cc:1272] CHECK failed: generated_database_->Add(encoded_file_descriptor, size): 
terminate called after throwing an instance of 'google::protobuf::FatalException'
  what():  CHECK failed: generated_database_->Add(encoded_file_descriptor, size): 
``` 

So for the time being I think it's best to go with this PR and use the bundled protobuf. We can always come up with a better fix later.
