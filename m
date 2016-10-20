From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Thu, 20 Oct 2016 11:42:25 +0000
Message-ID: <19064.c255082684@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-255082684
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more problem, when I try to run https://github.com/apache/mesos/blob/master/src/examples/python/test_framework.py I get:

```
[libprotobuf ERROR google/protobuf/descriptor_database.cc:57] File already exists in database: mesos/mesos.proto
[libprotobuf FATAL google/protobuf/descriptor.cc:1018] CHECK failed: generated_database_->Add(encoded_file_descriptor, size): 
terminate called after throwing an instance of 'google::protobuf::FatalException'
  what():  CHECK failed: generated_database_->Add(encoded_file_descriptor, size): 
Aborted
```

I'm trying to write test framework for most user cases and run it as nixos test. Here's current state of tests https://gist.github.com/kamilchm/a03a49639eca49f19c4b3e785945630b#file-mesos-nix
