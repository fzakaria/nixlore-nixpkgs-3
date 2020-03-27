From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 281.0.0 -> 286.0.0
Date: Fri, 27 Mar 2020 18:02:55 +0000
Message-ID: <83509.c605170563@nixpkgs.nixlore.dev>
In-Reply-To: <83509@nixpkgs.nixlore.dev>
References: <83509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83509#issuecomment-605170563
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's in many different places, but I don't really see a way for us to keep track of all these on every bump:
```
$ ag subprocess.Popen -l | grep -v tests
lib/third_party/pyu2f/convenience/customauthenticator.py
lib/third_party/pygments/lexers/_scilab_builtins.py
lib/third_party/pygments/formatters/img.py
lib/third_party/kubernetes/config/exec_provider.py
lib/third_party/kubernetes/config/exec_provider_test.py
lib/third_party/gae_ext_runtime/ext_runtime.py
lib/third_party/dulwich/patch.py
lib/third_party/dulwich/client.py
lib/third_party/ml_sdk/cloud/ml/util/_file.py
lib/third_party/containerregistry/client/v1/docker_image_.py
lib/third_party/containerregistry/client/docker_creds_.py
lib/surface/code/dev.py
lib/surface/auth/git_helper.py
lib/googlecloudsdk/core/updater/update_manager.py
lib/googlecloudsdk/core/metrics.py
lib/googlecloudsdk/core/execution_utils.py
lib/googlecloudsdk/core/docker/client_lib.py
lib/googlecloudsdk/core/console/console_io.py
lib/googlecloudsdk/command_lib/util/ssh/ssh.py
lib/googlecloudsdk/command_lib/ml_engine/local_utils.py
lib/googlecloudsdk/command_lib/ml_engine/local_train.py
lib/googlecloudsdk/command_lib/interactive/browser.py
lib/googlecloudsdk/command_lib/interactive/coshell.py
lib/googlecloudsdk/command_lib/info_holder.py
lib/googlecloudsdk/command_lib/emulators/util.py
lib/googlecloudsdk/command_lib/emulators/proxy_util.py
lib/googlecloudsdk/command_lib/compute/diagnose/external_helper.py
lib/googlecloudsdk/command_lib/code/kubernetes.py
lib/googlecloudsdk/api_lib/sql/instances.py
lib/googlecloudsdk/api_lib/compute/openssl_encryption_utils.py
lib/googlecloudsdk/api_lib/app/runtimes/ruby.py
platform/bq/third_party/pyu2f/convenience/customauthenticator.py
platform/bq/third_party/google/apputils/basetest.py
platform/gsutil/third_party/pyu2f/pyu2f/convenience/customauthenticator.py
platform/gsutil/gslib/vendored/boto/boto/manage/cmdshell.py
platform/gsutil/gslib/vendored/boto/boto/manage/task.py
platform/gsutil/gslib/vendored/boto/boto/utils.py
platform/gsutil/gslib/metrics.py
platform/gsutil/gslib/utils/copy_helper.py
platform/gsutil/gslib/commands/perfdiag.py
platform/gsutil/gslib/commands/test.py
```

If there was a central place about what binaries google-cloud-sdk shells out, it'd be a different story, but for now I'd say we do some minimal testing, then merge bumps and fix eventual breakages once they're reported.

We can't test everything, and fixing up things once they are reported is probably better than staying with an old version, just because we feel comfortable with it.
