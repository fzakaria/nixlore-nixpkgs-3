From: "lunamystry" <lunamystry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j permissions fail on config, log, and data directories
Date: Sat, 19 Jan 2019 13:12:28 +0000
Message-ID: <21688.c455779225@nixpkgs.nixlore.dev>
In-Reply-To: <21688@nixpkgs.nixlore.dev>
References: <21688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21688#issuecomment-455779225
X-GitHub-Login: lunamystry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hope commenting on an old post like this is now frowned upon.

I came across a similar problem recently. I am learning both neo4j and nix. I'll present my progress in getting it working for nix-shell but I think a similar thing would work for a globally used neo4j. Then I will present why I think this works in the hopes that someone can correct me if I am wrong or add to my knowledge. 

## How I got it to work
My project structure is like this: 

```
[nix-shell:~/Projects/dee-dee]$ tree -L 1 .
.
├── default.nix
├── neo4j
│   ├── certificates
│   ├── data
│   ├── logs
│   ├── neo4j.conf
│   └── run
├── README.md
└── src
```
The content of neo4j.conf is:

```
[nix-shell:~/Projects/dee-dee]$ cat neo4j/neo4j.conf 
dbms.directories.logs=/home/lunamystry/Projects/dee-dee/neo4j/logs
dbms.directories.data=/home/lunamystry/Projects/dee-dee/neo4j/data
dbms.directories.run=/home/lunamystry/Projects/dee-dee/neo4j/run
dbms.directories.certificates=/home/lunamystry/Projects/dee-dee/neo4j/certificates
```
Then when inside the nix-shell I run:
```
[nix-shell:~/Projects/dee-dee]$ NEO4J_CONF=$PWD/neo4j neo4j start
```
The permission error goes away. Not sure if neo4j is working fine though. Still gonna check. 

## Why I think it works
The way neo4j works by default can't really work with nix since it tries to modify global state. Global state in this case is the logs, data, run and certificates directories. This is a problem since nix is installed in a hashed path by nix and this path changes with each update of the package (I think) and that means if I am storing these values (state) in that directory, then they would be unavailable in subsequent neo4j upgrades. 
The second problem is that this might cause data to be shared between users in systems with multiple users or user-profiles. This is because nix points to the same package for multiple users. 
The reason my configuration works is because I am placing the "state" in the directory of my project thus isolating it. So now multiple projects can use neo4j at the same time. 

## Future works
Can I NOT hard code the full directory path in the neo4j config?
Can I run neo4j when I enter a project and stop it when I exit the project?
