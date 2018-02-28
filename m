From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Wed, 28 Feb 2018 18:28:07 +0000
Message-ID: <35557.c369335425@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-369335425
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it doesn't seem to work:
```
2018-02-28 19:26 WARNING  apscheduler.scheduler                 Error getting due jobs from job store u'default': (sqlite3.OperationalError) no such table: apscheduler_jobs [SQL: u'SELECT apscheduler_jobs.id, apscheduler_jobs.job_state \nFROM apscheduler_jobs \nWHERE apscheduler_jobs.next_run_time <= ? ORDER BY apscheduler_jobs.next_run_time'] [parameters: (1519842395.895253,)] (Background on this error at: http://sqlalche.me/e/e3q8)
2018-02-28 19:26 WARNING  apscheduler.scheduler                 Error getting due jobs from job store u'default': (sqlite3.OperationalError) no such table: apscheduler_jobs [SQL: u'SELECT apscheduler_jobs.id, apscheduler_jobs.job_state \nFROM apscheduler_jobs \nWHERE apscheduler_jobs.next_run_time <= ? ORDER BY apscheduler_jobs.next_run_time'] [parameters: (1519842405.896621,)] (Background on this error at: http://sqlalche.me/e/e3q8)
2018-02-28 19:26 WARNING  apscheduler.scheduler                 Error getting due jobs from job store u'default': (sqlite3.OperationalError) no such table: apscheduler_jobs [SQL: u'SELECT apscheduler_jobs.id, apscheduler_jobs.job_state \nFROM apscheduler_jobs \nWHERE apscheduler_jobs.next_run_time <= ? ORDER BY apscheduler_jobs.next_run_time'] [parameters: (1519842415.898658,)] (Background on this error at: http://sqlalche.me/e/e3q8)
2018-02-28 19:27 WARNING  apscheduler.scheduler                 Error getting due jobs from job store u'default': (sqlite3.OperationalError) no such table: apscheduler_jobs [SQL: u'SELECT apscheduler_jobs.id, apscheduler_jobs.job_state \nFROM apscheduler_jobs \nWHERE apscheduler_jobs.next_run_time <= ? ORDER BY apscheduler_jobs.next_run_time'] [parameters: (1519842425.900076,)] (Background on this error at: http://sqlalche.me/e/e3q8)
2018-02-28 19:27 WARNING  apscheduler.scheduler                 Error getting due jobs from job store u'default': (sqlite3.OperationalError) no such table: apscheduler_jobs [SQL: u'SELECT apscheduler_jobs.id, apscheduler_jobs.job_state \nFROM apscheduler_jobs \nWHERE apscheduler_jobs.next_run_time <= ? ORDER BY apscheduler_jobs.next_run_time'] [parameters: (1519842435.902832,)] (Background on this error at: http://sqlalche.me/e/e3q8)
2018-02-28 19:27 WARNING  apscheduler.scheduler                 Error getting due jobs from job store u'default': (sqlite3.OperationalError) no such table: apscheduler_jobs [SQL: u'SELECT apscheduler_jobs.id, apscheduler_jobs.job_state \nFROM apscheduler_jobs \nWHERE apscheduler_jobs.next_run_time <= ? ORDER BY apscheduler_jobs.next_run_time'] [parameters: (1519842445.906124,)] (Background on this error at: http://sqlalche.me/e/e3q8)
2018-02-28 19:27 WARNING  apscheduler.scheduler                 Error getting due jobs from job store u'default': (sqlite3.OperationalError) no such table: apscheduler_jobs [SQL: u'SELECT apscheduler_jobs.id, apscheduler_jobs.job_state \nFROM apscheduler_jobs \nWHERE apscheduler_jobs.next_run_time <= ? ORDER BY apscheduler_jobs.next_run_time'] [parameters: (1519842455.908281,)] (Background on this error at: http://sqlalche.me/e/e3q8)
```
I started with an empty sqlite db and I just get that.
