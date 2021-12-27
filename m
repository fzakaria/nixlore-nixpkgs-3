From: "keoko" <keoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elasticsearch ES_HOME variable missing and runtime /nix/store access
Date: Mon, 27 Dec 2021 20:25:57 +0000
Message-ID: <49102.c1001740246@nixpkgs.nixlore.dev>
In-Reply-To: <49102@nixpkgs.nixlore.dev>
References: <49102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49102#issuecomment-1001740246
X-GitHub-Login: keoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Radivarig I've been able to make it run with this workaround: 

```
NIXPKGS_ALLOW_UNFREE=1 nix-shell -p elasticsearch7
export ES_HOME=$(dirname $(dirname $(which elasticsearch)))
ES_PATH_CONF=./conf/elasticsearch/ elasticsearch -d -p $(pwd)/var/run/elasticsearch.pid
```
In folder ` conf/elasticsearch` I copied all files in ES_HOME/config and changed the following:
- in `elasticsearch.yml` I changed the `path.logs` and `path.data` to a writable folder.
- in `jvm.options` I changed some references to log files like `gc.log` to a writable file.
