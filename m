From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eclipse: how to pass -javaagent
Date: Mon, 16 Apr 2018 22:40:02 +0000
Message-ID: <39015.c381772473@nixpkgs.nixlore.dev>
In-Reply-To: <39015@nixpkgs.nixlore.dev>
References: <39015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39015#issuecomment-381772473
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using Lombok in this way for quite a while. It is important to note that Lombok is quite particular about versions so it is very important that you use the same version that is used by Maven (or whatever build system you have). In my case I couldn't use the Nixpkgs version and instead use a specific version from inside my ~/.m2 directory though:

```
jvmArgs = [ "-javaagent:/home/rah/.m2/repository/org/projectlombok/lombok/1.16.18/lombok-1.16.18.jar" ];
```

Which specific problem are you experiencing?
