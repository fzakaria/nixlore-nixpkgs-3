From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add services.jenkins.jobBuilder option
Date: Thu, 22 Oct 2015 20:10:14 +0000
Message-ID: <10551.c150342649@nixpkgs.nixlore.dev>
In-Reply-To: <10551@nixpkgs.nixlore.dev>
References: <10551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10551#issuecomment-150342649
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, jenkins-job-builder supports JSON too, and since nix has `builtins.toJSON`, can't this API will just be like:

```
services.jenkins = {
  enable = true;
  jobs = [
    { 
      job = {
        name= "jenkins-job-test";
        builders = [
          { shell = "echo 'Hello world!"; }
        ];
      };
    }
  ];
};
```

It looks more nix-ish in my opinion. Also, one can configure the jobs in/programatically more easily if they're in nix syntax.
