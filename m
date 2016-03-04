From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taktuk: init at 3.7.5
Date: Fri, 04 Mar 2016 08:47:04 +0000
Message-ID: <13656.c192187483@nixpkgs.nixlore.dev>
In-Reply-To: <13656@nixpkgs.nixlore.dev>
References: <13656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13656#issuecomment-192187483
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 it's weird:
- perl is already in the buildInputs
- It builds ok for me, and the resulting perl script uses the good perl binary:

```
    bzizou@killeen:~/nixpkgs$ head -1 $(which taktuk)                      
    #!/nix/store/s5hmy8kv1w151a1z4wy57csla3c11jr9-perl-5.20.3/bin/perl -w 
```

And during the build, I can see:
`checking for perl... /nix/store/s5hmy8kv1w151a1z4wy57csla3c11jr9-perl-5.20.3/bin/perl`

I can patch, but why in your case does the build uses /usr/bin/perl?
