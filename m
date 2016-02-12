From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub config corrupted rendering system unbootable
Date: Fri, 12 Feb 2016 16:55:27 +0000
Message-ID: <12949.c183411367@nixpkgs.nixlore.dev>
In-Reply-To: <12949@nixpkgs.nixlore.dev>
References: <12949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12949#issuecomment-183411367
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys,

@mdorman, I'm really sorry that my changes messed up your boot! I didn't realize grub paths can be relative. 

I did some testing and found that File::Spec->canonpath() seems to have the correct behavior; it keeps relative paths relative but removes double backslashes:

```
$ perl -MFile::Spec -le 'print File::Spec->canonpath("//")' 
/
$ perl -MFile::Spec -le 'print File::Spec->canonpath("./test")' 
test
$ perl -MFile::Spec -le 'print File::Spec->canonpath("a/b/c")' 
a/b/c
$ perl -MFile::Spec -le 'print File::Spec->canonpath("//test")'
/test
```

I made a new pull request #12956 using File::Spec->canonpath() instead of Cwd::abs_path(). Can you guys check it out to see if it will work without breaking people's grub config? Thanks again and sorry for my mistake!
