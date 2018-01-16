From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release-17.09: ELK: 5.6.1 -> 5.6.5 & add ELK 6.1.0
Date: Tue, 16 Jan 2018 23:36:31 +0000
Message-ID: <33860.c358144155@nixpkgs.nixlore.dev>
In-Reply-To: <33860@nixpkgs.nixlore.dev>
References: <33860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33860#issuecomment-358144155
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb no problem, I understand.

@fpletz would you be able to make a decision on this? 

To sum up this cherry-pick PR:

* This PR performs bug-fix upgrades for the attributes `elasticsearch5`, `logstash5`, `kibana5` and the beats (`filebeat`, `heartbeat`, `metricbeat` and `packetbeat`).

* It *adds* the attributes  `elasticsearch6`, `logstash6`, `kibana6` and the beats (`filebeat6`, `heartbeat6`, `metricbeat6` and `packetbeat6`).

* Although this PR adds a new major release of the ELK stack it doesn't break backwards-compatibility because we leave the existing `elasticsearch5` (and others) attributes. 

* I think it's important that we add ELK-6 to NixOS-17.09 in order for our users to get bug and security fixes. ~~Note that the ELK project doesn't maintain old major versions like, for example, the PostgreSQL project does. So in order to fix bugs in elasticsearch-5.6.5 users need to upgrade to ELK-6.~~
EDIT: I just discovered that they do [release new versions in the ELK-5 line](https://www.elastic.co/guide/en/kibana/5.6/release-notes-5.6.6.html).

* The last point begs the question why we don't just drop all the separate versions and only provide ELK-6.1.0 since that has all the bug fixes. Well, ELK-6 has some [breaking changes](https://www.elastic.co/guide/en/elasticsearch/reference/current/breaking-changes-6.0.html) so I want to give users the option to move to ELK-6 on their own time-scale.
