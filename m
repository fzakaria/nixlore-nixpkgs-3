From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elasticsearch run failed with ulimit value too low.
Date: Tue, 28 Aug 2018 14:04:38 +0000
Message-ID: <43967.c416596450@nixpkgs.nixlore.dev>
In-Reply-To: <43967@nixpkgs.nixlore.dev>
References: <43967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43967#issuecomment-416596450
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolve it.
```bash
    su - root -c "ulimit -n 65536 && sysctl -w vm.max_map_count=262144 && su - ${USER} -c '
      ulimit -u 4096
      export ES_HOME=${ES_HOME}
      export ES_PATH_CONF=${ES_PATH_CONF}
      echo ${start_elasticsearch_cmd}
      ${start_elasticsearch_cmd}
    '"
```
