From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 11:42:04 +0000
Message-ID: <520196.rc4992768972@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4992768972
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220114204.rXHJo9_eASZVLPYF1c5apm2fPPs7yHmb3ubkfNhTVDQ@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +    # therefore they're added ass passthru tests
> +    disabledTests = [ ];
> +    enabledTests = [
> +      "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
> +      "start_works_when_log_dir_cannot_be_created"
> +      "bridge_streams_what_it_can_with_the_loaded_definitions"
> +    ];
> +  };

I Like this thinking, but here's how I'd do it:

```suggestion
  pythonImportsCheck = [ "resurrector" ];
  
  disabledTests = finalAttrs.passthru.flakyTests;
  
  passthru = {
    flakyTests = [
      "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
      "start_works_when_log_dir_cannot_be_created"
      "bridge_streams_what_it_can_with_the_loaded_definitions"
    ];
    tests.flaky = finalAttrs.finalPackage.overrideAttrs {
      # Keep the non-flaky tests disabled
      disabledTests = lib.subtractLists finalAttrs.passthru.flakyTests finalAttrs.finalPackage.disabledTests;
      enabledTests = finalAttrs.passthru.flakyTests;
    };
  };
```

And thus not write the list of flaky tests twice.
