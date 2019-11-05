From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ansible: 2.8.4 -> 2.9.2
Date: Tue, 05 Nov 2019 23:09:58 +0000
Message-ID: <72844.r312105074@nixpkgs.nixlore.dev>
In-Reply-To: <72844@nixpkgs.nixlore.dev>
References: <72844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72844#pullrequestreview-312105074
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Careful here, Ansible minor versions introduce breaking changes and require [some porting](https://docs.ansible.com/ansible/latest/porting_guides/porting_guide_2.9.html).
That's why we have `ansible_2_6`, `ansible_2_7` and `ansible` = Ansible 2.8

OTOH there is a [v2.8.**6**](https://github.com/ansible/ansible/blob/stable-2.8/changelogs/CHANGELOG-v2.8.rst) available and it contains CVE fixes too. So it should probably be updated to that version and backported.
\+ same CVE fixes in [v2.6.20](https://github.com/ansible/ansible/blob/stable-2.6/changelogs/CHANGELOG-v2.6.rst) and [v2.7.14](https://github.com/ansible/ansible/blob/stable-2.7/changelogs/CHANGELOG-v2.7.rst)
