From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Fri, 03 Aug 2018 09:41:24 +0000
Message-ID: <44389.c410202413@nixpkgs.nixlore.dev>
In-Reply-To: <44389@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#issuecomment-410202413
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good change! However, we should handle the other components in the ELK stack as well: 

* `kibana` is at 4.6.5 which is also EOL. So we should set: `kibana = kibana6`
* `logstash` is at 2.4.0 which is also EOL. So we should set: `logstash = logstash6`
* Then we have the beats: `filebeat`, `heartbeat`, `metricbeat` and `packetbeat` which are currently pointing to version 5. I propose we set `filebeat = filebeat6`, `heartbeat = heartbeat6`, `metricbeat = metricbeat6` and `packetbeat = packetbeat6`. And add the new attributes:  `filebeat5`, `heartbeat5`, `metricbeat5` and `packetbeat5` and point them to version 5.
