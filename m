From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 19.5.10 -> 19.6.4
Date: Wed, 16 Dec 2026 06:41:23 +0000
Message-ID: <602647.c7761787286@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647#issuecomment-7761787286
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216064123.jI36eqkGjSve5OgTF2t64FdbWK8o6qRdUfdGVK59g90@z>

It still doesn't work. Please run the test on your machine
```
[189.68s] subtest: Push a commit via SSH
[189.68s] gitlab: must succeed: GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/dev/null" git clone gitlab@gitlab:alice/test-alice.git
gitlab # Cloning into 'test-alice'...
gitlab # Warning: Permanently added 'gitlab' (ED25519) to the list of known hosts.
gitlab # [  186.775695] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:02.984Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"BatchedGitRefUpdates::CleanupSchedulerWc}
gitlab # [  186.790324] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:02.999Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Database::BatchedBackgroundMigration::S2}
gitlab # [  186.805136] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.014Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Ci::Catalog::Resources::ProcessSyncEveno}
gitlab # [  186.822334] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.031Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"LooseForeignKeys::MergeRequestDiffCommi,}
gitlab # [  186.837064] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.046Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Database::BatchedBackgroundMigration::C,}
plicate-of":"3070980bcb95da541fb2f7f7","job_size_bytes":2,"pid":3322,"job_status":"deduplicated","message":"Authz::ProjectAuthorizations::RefreshWorker JID-6e09c48646eb71901b6ebb12: deduplicated: until executed","deduplication.type":"untilx}
gitlab # [  186.845482] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.054Z","retry":3,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Cells::LostTransactionRecoveryWorker","3}
gitlab # [  186.848190] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.057Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Database::BackgroundOperation::CiSchedu"}
gitlab # [  186.851892] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.061Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"LooseForeignKeys::CiPipelinesBuildsClean}
gitlab # [  186.856622] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.064Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Database::BatchedBackgroundMigrationWor"}
gitlab # [  186.868229] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.069Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Database::BackgroundOperation::SecSchedd}
gitlab # [  186.916942] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.082Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Ci::ScheduleUnlockPipelinesInQueueCronW_}
gitlab # [  186.917656] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.108Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"LooseForeignKeys::CleanupWorker","jid":5}
gitlab # [  186.917869] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.112Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Database::BackgroundOperation::MainSche,}
gitlab # [  186.918520] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.122Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"UserStatusCleanup::BatchWorker","jid":""}
gitlab # [  186.926619] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.126Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Database::BackgroundOperation::CiSchedud}
gitlab # [  186.939251] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.130Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Database::BackgroundOperation::SecSched"}
gitlab # [  186.951706] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.133Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":["rollup_minute"],"class":"Database::PgAshMaintenan"}
gitlab # [  186.964109] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.138Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"ConcurrencyLimit::ResumeWorker","jid":"c}
gitlab # [  186.976253] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.141Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"LooseForeignKeys::CiRunnersCleanupCronWx}
gitlab # [  186.988707] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.144Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Authz::ReverifyProjectAuthorizationsCrou}
gitlab # [  187.001168] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.147Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Database::BackgroundOperation::MainSchep}
gitlab # [  187.013699] sidekiq-cluster[3322]: {"severity":"INFO","time":"2026-12-16T06:39:03.150Z","retry":0,"queue":"default","version":0,"store":null,"queue_namespace":"cronjob","args":[],"class":"Namespaces::ProcessOutdatedNamespaceDes"}
gitlab # [  195.091332] sshd-session[3917]: Connection closed by authenticating user gitlab 2001:db8:1::1 port 35704 [preauth]
[204.69s] gitlab: output:
[204.69s] !!! Test "Push a commit via SSH" failed with error: "command `GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/dev/null" git clone gitlab@gitlab:alice/test-alice.git` failed (exit code 124)"
[204.69s] !!! Traceback (most recent call last):
[204.69s] !!!   File "<string>", line 93, in <module>
[204.69s] !!!     gitlab.succeed(
[204.69s] !!!
[204.69s] !!! RequestedAssertionFailed: command `GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/dev/null" git clone gitlab@gitlab:alice/test-alice.git` failed (exit code 124)
[204.69s] cleanup
[204.69s] kill QemuMachine (pid 47)
