From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible: Task runs into syntax error when using ansible_connection=netconf
Date: Thu, 31 Oct 2019 12:20:09 +0000
Message-ID: <71342.c548345627@nixpkgs.nixlore.dev>
In-Reply-To: <71342@nixpkgs.nixlore.dev>
References: <71342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71342#issuecomment-548345627
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current guess is that everything that goes through `ansible-connection` is broken, as Ansible wants to execute that as python, but the package currently installs a wrapper.

How can I disable wrapping for ansible-connection?

Update: Confirmed, it tries to execute the wrapper with Python:
https://github.com/ansible/ansible/blob/5be0668fb03e4dfc34c5f2ea2c504ba56e84a6f7/lib/ansible/executor/task_executor.py#L1061
https://github.com/ansible/ansible/blob/5be0668fb03e4dfc34c5f2ea2c504ba56e84a6f7/lib/ansible/executor/task_executor.py#L1085-L1088
