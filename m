From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL cannot be reloaded in place for routine configuration changes
Date: Sat, 11 Feb 2017 03:36:10 +0000
Message-ID: <5915.c279118170@nixpkgs.nixlore.dev>
In-Reply-To: <5915@nixpkgs.nixlore.dev>
References: <5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5915#issuecomment-279118170
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst 
3. detecting this stuff could be tricky, I think just a simple flag is enough to say that.
Let's say we impement set of flags
```
service.postgresql.postgresql-conf-path =
service.postgresql.pg-hba-path = 
```
They could be used in two ways

```
service.postgresql.postgresql-conf-path = "/var/lib/postgresql/my-dynamic.config";
# In this case user is responsible to delivery configuration, for example using another systemd service as dependency.
```
or
```
service.postgresql.postgresql-conf-path = pkgs.writeText "my-static-config" "....."
```
In that case user can chose what he wants. We could detect if the file is in nix store or not and based on that we could do "reload".

What do you think?


Besides that, @ocharles, I think quite a lot of configuration in postgres can be changed inside the database. You can set most of the configuration by running sql commands. Those options which can't be changed there probably require restart anyway (I'm only guessing here), I didn't cover you pg-hba case which would still be valid as external file which chanced.
